# chat/consumers.py
from apps.turnos.models import Ticket
import json
from asgiref.sync import async_to_sync
from channels.generic.websocket import WebsocketConsumer

class TurnoConsumerDispensador(WebsocketConsumer):
    def connect(self):
        self.canal_name = self.scope['url_route']['kwargs']['canal_name']
        self.room_group_name = 'turnos_%s' % self.canal_name

        # Join room group
        async_to_sync(self.channel_layer.group_add)(
            self.room_group_name,
            self.channel_name
        )

        self.accept()

    def disconnect(self, close_code):
        # Leave room group
        async_to_sync(self.channel_layer.group_discard)(
            self.room_group_name,
            self.channel_name
        )

    # Receive message from WebSocket
    def receive(self, text_data):
        text_data_json = json.loads(text_data)
        message = text_data_json['message']
        action = text_data_json['action']
        print(action)

        if message == 'nuevo ticket':
            # Send message to room group
            async_to_sync(self.channel_layer.group_send)(
                self.room_group_name,
                {
                    'type': 'chat_message',
                    'message': 'nuevo ticket',
                    'action': action,
                    'usuario':''
                }
            )

    # Receive message from room group
    def chat_message(self, event):
        message = event['message']
        usuario = event['usuario']
        action = event['action']
        # Send message to WebSocket
        self.send(text_data=json.dumps({
            'message': message,
            'usuario': usuario,
            'action': action,
        }))


class TurnoConsumerCliente(WebsocketConsumer):
    def connect(self):
        self.canal_name = self.scope['url_route']['kwargs']['canal_name']
        self.room_group_name = 'turnos_%s' % self.canal_name

        # Join room group
        async_to_sync(self.channel_layer.group_add)(
            self.room_group_name,
            self.channel_name
        )

        self.accept()

    def disconnect(self, close_code):
        # Leave room group
        async_to_sync(self.channel_layer.group_discard)(
            self.room_group_name,
            self.channel_name
        )

    # Receive message from WebSocket
    def receive(self, text_data):
        text_data_json = json.loads(text_data)
        message = text_data_json['ticket']
        usuario = text_data_json['usuario']
        action = text_data_json['action']
        print(action)

            # Send message to room group
        async_to_sync(self.channel_layer.group_send)(
            self.room_group_name,
            {
                'type': 'chat_message',
                'message': message,
                'usuario': usuario,
                'action': action,
                'solicitud': 'llamado',
            }
        )

    # Receive message from room group
    def chat_message(self, event):
        message = event['message']
        
        # Send message to WebSocket
        if event['usuario'] != '':
            action = event['action']
            if action != 'rellamar':
                solicitud = event['solicitud']
                usuario = event['usuario']
                action = event['action']
                self.send(text_data=json.dumps({
                    'message': message,
                    'usuario': usuario,
                    'solicitud': solicitud,
                    'action':action,
                }))
            else:
                solicitud = event['solicitud']
                usuario = event['usuario']
                self.send(text_data=json.dumps({
                    'message': message,
                    'usuario': usuario,
                    'solicitud': solicitud,
                }))
        else:
            action = event['action']
            self.send(text_data=json.dumps({
                'message':message,
                'action': action
            }))

