Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B387B606A31A
	for <linux-phy@archiver.kernel.org>; Mon, 21 Dec 2026 21:51:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ss1opAep;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KcTObXXs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=dVmzhqmAQb/O6+2e3tFRH2/B60ykIjyr5W2sPMunRwk=; b=Ss1opAeprKNNcrSothRG4IOgVB
	bJx4l04QbFXyRsskV6cNe3LRfxuZEEqhqXBrp17mEgr3v26WwCe5zX2FOeBPAwkSGNcx4g/MqoUeq
	RyPrxhZvfhTvmbMblgOnQVp7JdJkKf30kEbUnFkcrRIsiXE77N/Ei9waOQSU9+h9eE7CX4l4hNTiX
	LQbD4cXfA9ApRnRbWwre4Iov++UOhMuepHtUaCEpycGIYVNIvVx2nPnXsXjiMufV/r/vsnEiItFln
	Zt302sJtXZzG5j9qyHtVWosh5N1lSkwq2UIjBAdtVTWI7ibmunkgZdGWZZkCLonN0r+tWZaha5dEx
	K+vMVKqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xflHu-00000009FvS-0BDm;
	Mon, 21 Dec 2026 21:51:22 +0000
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xflHr-00000009Fuk-0TZG
	for linux-phy@lists.infradead.org;
	Mon, 21 Dec 2026 21:51:21 +0000
Received: by mail-dy1-x132e.google.com with SMTP id 5a478bee46e88-38a2a394335so216914eec.1
        for <linux-phy@lists.infradead.org>; Mon, 21 Dec 2026 13:51:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797889878; x=1798494678; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3VTrh83UmCZYwVyf4K+V9JFlej6i1jSA22ZZXKnTu3w=;
        b=KcTObXXsW5LybFWgzZ2/WJAfWb2WeUhoZck9331SpacGrffj+KpbGa5FMHmy3Kb2v/
         X9wtwnkH6Dxtx/Oxvj2DPmefSPdT5y6Ea4iNuWfeoKHisdnOAGkvYOOLwXPlLJnWcQnQ
         SenfhARHgW/nXAaYuTbIgMs663hgvXt+Dk79KudfJ7GMYsPE7A4HCi53TqxnEUmWV744
         V0He9WCOd6kGdHMFbmLfDiLr5+G1Mx+y4lAWUNFx6bGt9bOEWZRM7AHrglM/k9CmDU+K
         NXyGQEemC11LV2m1KIsb/lxGYU0/u1v0KbDahrd+9kcGerlIIJiBCLVNk+Nmwhw4JFJC
         lwHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797889878; x=1798494678;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3VTrh83UmCZYwVyf4K+V9JFlej6i1jSA22ZZXKnTu3w=;
        b=cGPFfvt1XvPswKuhs+xe5vAi9QuVARe9PPxH5eIEzQtkJJbbQjm8+KM2zZQsonyXu4
         ZNTkkv8zblOS5iNJYTmaSF6gEgvS7e7oiSaSczaxrsCJWKAOK0NRjg5RUfaNJK/9QshK
         8K82Zqp/eoaFtvb99b3FnGsjuIsZGc8DWrlEQ0DxQJEuSt/pZvbAkP1F2vFx6SdLotrU
         fj4No+LYHidKCBpn1etWhfthUJyJ/nxbQP9TfslgHlCoZQbpI0YeCHL/6qusDGsM2yUe
         m/pg3CMR4TTusbL4K2722eF4gMIS+3h2O9Li3zWVKtn6MBeUomVDhxO+WKmFO4E2gHH6
         b5nQ==
X-Forwarded-Encrypted: i=1; AL+hErEkaIq6G6gpVhCrRrxQTpKg+dF3UPc9jDASb+7f9uz7RAf3lIcXcfcdd5AY48sXgiEs2zE5onr73i4=@lists.infradead.org
X-Gm-Message-State: AB4q+uG///dT2Nh9iyMGIp4+bH0UU8zj3WBqZpAD8bSODgFpsq6V0AK5
	/elQCpANHQ9hMoXgGUbjbGTklfwuxm72QB/QxhL2o9+sVkZYMZ2+8sL4
X-Gm-Gg: AZFdTZd0Nfl5lBN94ySOrtu/haLHvk02NIEZFdmKKh/HufTdhwH7WE/Hm5ik8iK1nGI
	oxDQxxnNkIGNdHO0Cfr8xJTX9EVGRKBhriesNxOO3pXyq9E8XycDQM4vDxp3o+DO9SfVFfOh6J9
	QbiTuHzjiIrqxzAvP5KoroA9P1tl9Fy4G2pZs64cGTzFEYG3lwWBbFwz2uTp1/Wg7M2eiHARccS
	Ecb3uiHkQkUDDkgBeXixWKat2ZHWDQqjbpYfiNmgRThli2R0Pdw+0/J84mTsTi46sy385QBa7RP
	7mEZkF2D9Xd3FL/Y5LZ9tXdh4A49D3nCnFgERTS0KZw5IjYD3F4hdwO5FVOOPx96PVaqRCYEjTN
	0vdEUkCiDW6lkxBvmGEpXwspOKOlH2rqUnkOXYoNi22tBlFugbY8sbtjy0aRG1eY7b39OErdj+K
	MbqxZEap68sBpJ3TRbNsHGGRJvQAi6S6fYm9l5qIqdoas/tZ1R+TK6o7aokd+ltBg96l0OHu3q6
	0JN7vUOjrlBHEggKBRd/0cDVBep1YE4RU584hEzGRWeKXLGa2S7auUQGzXlz++EFsnju0CL0Kzm
	+3ji1al/FiuXbiId/6I2MfJMA7L0xVBXT41SLqP6zVbzygNzuD9uJAiU52FX
X-Received: by 2002:a05:7300:8c14:b0:386:a70b:75dc with SMTP id 5a478bee46e88-38a9a32f316mr12040616eec.11.1797889877681;
        Mon, 21 Dec 2026 13:51:17 -0800 (PST)
Received: from [192.168.0.2] ([197.250.83.30])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm28206745c88.0.2026.12.21.13.51.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 13:51:17 -0800 (PST)
From: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Subject: [PATCH v2 0/6] ZTE zx297520v3 USB support
Date: Tue, 22 Dec 2026 00:50:00 +0300
Message-Id: <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/z2OSw6CMBRFt0Le2Jp+qAoj92EYtPUJNQLaFoIS9
 m4pxuFJzv3M4NFZ9FBmMzgcrbd9F4HvMjCN6mok9hoZOOUHxtiRfCZeDF4TI1RBlZaFkDlE++n
 wZqfUdKk29oO+owlr/Gc4fA1xImwaaOWRmL5tbSizDqdA0gxnDNaKxvrQu3f6NrKU2G5w+r8xM
 kKJprkQXJ5QMn2uW2Uf+9gK1bIsX6bTdTzhAAAA
X-Change-ID: 20261117-zx29usb-c3a90ab59354
To: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>, 
 Navid Ghahremani <ghahramani.navid@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, linux-pm@vger.kernel.org, 
 linux-phy@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4794;
 i=stefandoesinger@gmail.com; h=from:subject:message-id;
 bh=5yEiep95rXa5Lf572xtHF5BYSuf9gvmMHO6F4Pium4c=;
 b=owEBiQJ2/ZANAwAIAT0TvMhUTxoiAcsmYgBrKZ8c8IS5190iKFKpg57f1T2T0xl0W+Ux5vNdz
 a9Wi7pnmE+JAk8EAAEIADkWIQRDFvS2qgVbJ5UyXWw9E7zIVE8aIgUCaymfHBsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQPRO8yFRPGiLNaxAAm11yP9Z02DS8BjxgitVqP243vX0VtYo
 Ca8QZA+XwAzAVB17n767v0TAVsUxrZU0FP6OmDZHQHIDENHrpW/W+dzKxjULCgsnYuq1IdfMLYI
 7oXVWoriZ1eIDAddeOvnA931Q0FLnOIHSnNQLvMtiK421VX98x8rS8MdPFBK+flJBXLAzIZgM+u
 T6fl/AyzhWLMc2gk4Xzem6dJSQrBcib3DXY8O2HUXhtP1gnCMFPmM2HvnALCPq3Cl/fPIYR17tP
 6ZwqNG+5nA1lNH/JezslM0wc2WaZrV4w8cf7/9AYNshE69zAb1pyszJAFuB2YQL6rR59MVBbzQn
 NIBtfb8yP9z3JbTVHo+q+SKZ76AeN2XZPHMxcF91q6kRCg32P97SmyHV70xBhJk3DAeQhIy5PfJ
 X6L31cT3dUpGUpfJ2d3kS+dCfMvcFCohcDVrkAKkAohTh8GnPz49smmDNMd4K9kG6+M4NkVCrHQ
 oDmXb/TrKyZJagg3Fg30hlnLdznxwRO0I2ABsGwnUTandULdCmmj7iR4dmfBsCcRwz3LrMgWkuV
 qDEqxq2yKtN0H0GMjJNM/1i57pai+SiW3JBv8ar6o3linLUxyeFRlPACIOdJIgh4s76j1xy8vvk
 c0Ld2fM+XzvfCDDGLTN3vW5EfZ1shXlyf4+ejMwNxk6R/A2txczc=
X-Developer-Key: i=stefandoesinger@gmail.com; a=openpgp;
 fpr=4F9C2C8728019633893EBBB98CB81F9A72BBA155
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_135119_162608_24D29B8B 
X-CRM114-Status: GOOD (  23.61  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGksCgpUaGlzIHNlcmllcyBleHBhbmRzIHRoZSBkZXZpY2UgdHJlZSBhbmQgZHJpdmVycyBmb3Ig
dGhlIHp4Mjk3NTIwdjMgYm9hcmQKZW5vdWdoIHRvIGVuYWJsZSB0aGUgRFdDMiBVU0IgY29udHJv
bGxlciBmb3VuZCBvbiB0aGlzIGJvYXJkLiBUaGlzCnNlcmllcyBkZXBlbmRzIG9uIHRoZSB6eDI5
Y2xrIE1GRCBkcml2ZXIgdGhhdCBoYXMgYmVlbiBhY2NlcHRlZCBpbnRvIHRoZSAKTUZEIHRyZWUs
IGJ1dCBub3QgeWV0IG1lcmdlZCBpbnRvIGxpbnV4LW5leHQuCgpUaGUgaW5kaXZpZHVhbCBwYXRj
aGVzIGNvbnRhaW4gYSBkZXNjcmlwdGlvbiBvZiB3aGF0IHRoZXkgZG8gYW5kIHRoZSAKcmF0aW9u
YWxlIGZvciBkZXNpZ24gZGVjaXNpb25zLiBIZXJlIGlzIGEgcXVpY2sgb3ZlcnZpZXc6CgpQYXRj
aCAxOiBEVCBiaW5kaW5ncyBmb3IgdGhlIG5vZGUgY29udGFpbmluZyB0aGUgbmVjZXNzYXJ5IHBv
d2VyIGNvbnRyb2xzClBhdGNoIDI6IEFkZCB0aGUgc29jc3lzIG5vZGUgdG8gdGhlIE1GRCBkcml2
ZXIKUGF0Y2ggMzogVGhlIHBvd2VyIGRvbWFpbiBkcml2ZXIKUGF0Y2ggNDogQSBtaW5pbWFsIFVT
QiBQSFkgZHJpdmVyClBhdGNoIDUsIDY6IExpbmsgaXQgdG9nZXRoZXIgaW4gdGhlIERUUwoKRGVw
ZW5kZW5jaWVzOiAxLTQtNSBkZXBlbmQgb24gZWFjaCBvdGhlciBhdCBidWlsZCAvIERUUyB2YWxp
ZGF0aW9uIHRpbWUuCjIsIDMsIDQgYXJlIGJ1aWxkIHRpbWUgaW5kZXBlbmRlbnQgYnV0IG5lZWQg
dGhlaXIgcHJldmlvdXMgcGF0Y2hlcyB0byBiZSAKZW5hYmxlZCBhdCBydW50aW1lLgoKVGhlIE1B
SU5UQUlORVJTIGFkZGl0aW9ucyBhcmUgZ29pbmcgdG8gY2F1c2UgaXNzdWVzIHRob3VnaC4gT25j
ZSB0aGUgCnBhdGNoZXMgaGF2ZSBiZWVuIHJldmlld2VkIEkgY2FuIGVpdGhlciB0YWtlIHRoZW0g
b3V0IG9yIGNyZWF0ZSBhbiAKaW1tdXRhYmxlIGJyYW5jaC4KClRoZSBvcGVuIHF1ZXN0aW9uczoK
CjEpIEhvdyBtdWNoIGRvY3VtZW50YXRpb24gaXMgYXBwcm9wcmlhdGUgaW4gdGhlIGJpbmRpbmcg
LnlhbWw/CgpJIHdhbnQgdG8gZG9jdW1lbnQgdGhlIGlkZW50aWZpZWQgcmVnaXN0ZXJzICpzb21l
d2hlcmUqLCBhbmQgc2luY2UgdGhlIAp5YW1sIGxpdmVzIGluIERvY3VtZW50YXRpb24vIEkgcHV0
IGl0IHRoZXJlLiBJIGRvIHVuZGVyc3RhbmQgdGhvdWdoIGlmIAp0aGUgTGludXgga2VybmVsIGRv
ZXNuJ3Qgd2FudCB0byBiZSBhIGJhY2t1cCBTb0MgZGF0YXNoZWV0LgoKMikgUG93ZXIgZG9tYWlu
IHZzIHJlc2V0OgoKVGhlIHBtIGRvbWFpbiBjb250cm9sbGVyIGhhcyBhIHJlc2V0LCBpc29sYXRp
b24gYW5kIHBvd2VyIHJlZ2lzdGVyIGZvciAKZWFjaCBvZiB0aGUgNSAobWF5YmUgbW9yZSkgZGV2
aWNlcyBpdCBjb250cm9scy4gTXkgYmluZGluZyBsaW5rcyB0aGVtIAp0b2dldGhlciBpbnRvICNw
b3dlci1kb21haW4tY2VsbHMuCgpUbyBzdGFydCB1cCB0aGUgR1NNIGNvbnRyb2xsZXIsIGl0cyBk
cml2ZXIgd2lsbCBoYXZlIHRvIGFzc2VydCBhbmQgCmRlYXNzZXJ0IHRoZSByZXNldC4gVGhlIEdT
TSBjb250cm9sbGVyIChEZXJpdmVkIGZyb20gYW4gSW5maW5lb24gClBNQjg4NzcpIGhhcyBhIHNl
bGYtYXJtaW5nIHdhdGNoZG9nIGFuZCBhZnRlciAyLjUgbXMgaXQgc3RvcHMgCnJlc3BvbmRpbmcu
IFdpdGggdGhlIHBvd2VyIGRvbWFpbiBpdCBpcyBzb21ld2hhdCBhd2t3YXJkOgoKZGV2bV9wbV9y
dW50aW1lX3NldF9hY3RpdmVfZW5hYmxlZCgpCnBtX3J1bnRpbWVfZ2V0X25vcmVzdW1lKCkKcG1f
cnVudGltZV9wdXRfc3luY19zdXNwZW5kKCkKcG1fcnVudGltZV9yZXN1bWVfYW5kX2dldCgpCgpB
bmQgaG9wZSBub3RoaW5nIGVsc2UgaXMgaG9sZGluZyB0aGUgZGV2aWNlIGFuZCB0aGF0IHJ1bnRp
bWUgUE0gaXMgCmFjdHVhbGx5IGNvbXBpbGVkIGludG8gdGhlIGtlcm5lbC4KCkxpZmUgd291bGQg
YmUgZWFzaWVyIGlmIEkgZXhwb3NlIHRoZSBHU00gcmVzZXQgYml0cyBhcyAjcmVzZXQtY2VsbHMu
IApPdG9oLCBJJ2QgcHJlZmVyIG5vdCB0byBkbyB0aGF0IGZvciBVU0IsIGFzIFVTQiBhbHJlYWR5
IGhhcyAzIGRpZmZlcmVudCAKcmVzZXQgY29udHJvbHMgYWxyZWFkeSBhbmQgYWRkaW5nIGFub3Ro
ZXIgaXMgYXdrd2FyZC4gSSBjb3VsZCBvZiBjb3Vyc2UgCmFsc28gaGlkZSB0aGUgVVNCIHJlc2V0
IGFuZCBleHBvc2UgdGhlIEdTTSByZXNldHMuCgpGb3Igbm93IEkgcG9zdHBvbmVkIHRoZSBpc3N1
ZSBhbmQgZG9uJ3QgYWRkIEdTTSByZWxhdGVkIGNvbnRyb2xzIHRvIHRoZSAKYmluZGluZ3MgYXQg
YWxsLgoKLS0tCkNoYW5nZXMgaW4gdjI6Ci0gRml4ZWQgaXNzdWVzIHBvaW50ZWQgb3V0IGJ5IFNh
c2hpa28KLSBSZW1vdmVkIHRoZSByZXNldCBtZmQgY2hpbGQgZnJvbSB0aGUgc29jc3lzIE1GRF9D
RUxMUyBsaXN0IGZvciBub3csIApJJ2xsIGFkZCBpdCB3aGVuIHN1Ym1pdHRpbmcgdGhlIHJlbGV2
YW50IGNvbnN1bWVycwotIFJlbW92ZWQgbWFudWFsIGRldmxpbmsgdG8gcG1kb21haW4gY29uc3Vt
ZXJzCgpUbzogU3RlZmFuIETDtnNpbmdlciA8c3RlZmFuZG9lc2luZ2VyQGdtYWlsLmNvbT4KVG86
IFJvYiBIZXJyaW5nIDxyb2JoQGtlcm5lbC5vcmc+ClRvOiBLcnp5c3p0b2YgS296bG93c2tpIDxr
cnprK2R0QGtlcm5lbC5vcmc+ClRvOiBDb25vciBEb29sZXkgPGNvbm9yK2R0QGtlcm5lbC5vcmc+
ClRvOiBQaGlsaXBwIFphYmVsIDxwLnphYmVsQHBlbmd1dHJvbml4LmRlPgpUbzogTGVlIEpvbmVz
IDxsZWVAa2VybmVsLm9yZz4KVG86IFVsZiBIYW5zc29uIDx1bGZoQGtlcm5lbC5vcmc+ClRvOiBW
aW5vZCBLb3VsIDx2a291bEBrZXJuZWwub3JnPgpUbzogTmVpbCBBcm1zdHJvbmcgPG5laWwuYXJt
c3Ryb25nQGxpbmFyby5vcmc+ClRvOiBNYW5pdmFubmFuIFNhZGhhc2l2YW0gPG1hbmlAa2VybmVs
Lm9yZz4KVG86IEFndXN0aW4gU2FudGlhZ28gSXNhc21lbmRpIDxpc2FzbWVuZGkuYWd1c0BnbWFp
bC5jb20+ClRvOiBOYXZpZCBHaGFocmVtYW5pIDxnaGFocmFtYW5pLm5hdmlkQGdtYWlsLmNvbT4K
Q2M6IGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZwpDYzogZGV2aWNldHJlZUB2
Z2VyLmtlcm5lbC5vcmcKQ2M6IGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmcKQ2M6IG1mZEBs
aXN0cy5saW51eC5kZXYKQ2M6IGxpbnV4LXBtQHZnZXIua2VybmVsLm9yZwpDYzogbGludXgtcGh5
QGxpc3RzLmluZnJhZGVhZC5vcmcKCi0tLQpTdGVmYW4gRMO2c2luZ2VyICg2KToKICAgICAgZHQt
YmluZGluZ3M6IHNvYzogenRlOiBEb2N1bWVudCB6eDI5NzUyMHYzIHNvY3N5cyBjb250cm9sbGVy
CiAgICAgIG1mZDogengyOTc1MjB2MzogQWRkIHNvY3N5cyB0byB0aGUgbWZkIGhvc3QgZHJpdmVy
CiAgICAgIHBtZG9tYWluOiB6dGU6IEFkZCBhIHp4Mjk3NTIwdjMgcG93ZXIgZG9tYWluIGRyaXZl
cgogICAgICBwaHk6IHp0ZTogQWRkIGEgengyOSBVU0IgUEhZIGRyaXZlci4KICAgICAgQVJNOiBk
dHM6IHp0ZTogRGVjbGFyZSBub2RlcyB0byBlbmFibGUgdGhlIGJvYXJkJ3MgZHdjMiBjb250cm9s
bGVyCiAgICAgIEFSTTogZHRzOiB6dGU6IERlY2xhcmUgdGhlIEhTSUMgY29udHJvbGxlciBub2Rl
CgogLi4uL2JpbmRpbmdzL3NvYy96dGUvenRlLHp4Mjk3NTIwdjMtc29jc3lzLnlhbWwgICAgfCAx
MDAgKysrKysrKysKIE1BSU5UQUlORVJTICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgIHwgICA0ICsKIGFyY2gvYXJtL2Jvb3QvZHRzL3p0ZS96eDI5NzUyMHYzLmR0c2kgICAg
ICAgICAgICAgIHwgIDQyICsrKysKIGRyaXZlcnMvbWZkL3p0ZS16eDI5NzUyMHYzLWNybS5jICAg
ICAgICAgICAgICAgICAgIHwgIDExICsKIGRyaXZlcnMvcGh5L0tjb25maWcgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgIHwgIDExICsKIGRyaXZlcnMvcGh5L01ha2VmaWxlICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgIHwgICAxICsKIGRyaXZlcnMvcGh5L3BoeS16eDI5LXVzYi5j
ICAgICAgICAgICAgICAgICAgICAgICAgIHwgMTgzICsrKysrKysrKysrKysrCiBkcml2ZXJzL3Bt
ZG9tYWluL0tjb25maWcgICAgICAgICAgICAgICAgICAgICAgICAgICB8ICAgMSArCiBkcml2ZXJz
L3BtZG9tYWluL01ha2VmaWxlICAgICAgICAgICAgICAgICAgICAgICAgICB8ICAgMSArCiBkcml2
ZXJzL3BtZG9tYWluL3p0ZS9LY29uZmlnICAgICAgICAgICAgICAgICAgICAgICB8ICAxNSArKwog
ZHJpdmVycy9wbWRvbWFpbi96dGUvTWFrZWZpbGUgICAgICAgICAgICAgICAgICAgICAgfCAgIDIg
KwogZHJpdmVycy9wbWRvbWFpbi96dGUvengyOTc1MjB2My1wbS1kb21haW4uYyAgICAgICAgfCAy
NzMgKysrKysrKysrKysrKysrKysrKysrCiBpbmNsdWRlL2R0LWJpbmRpbmdzL3Bvd2VyL3p0ZSx6
eDI5NzUyMHYzLXNvY3N5cy5oICB8ICAxMSArCiBpbmNsdWRlL2R0LWJpbmRpbmdzL3Jlc2V0L3p0
ZSx6eDI5NzUyMHYzLXJlc2V0LmggICB8ICAgMiArCiAxNCBmaWxlcyBjaGFuZ2VkLCA2NTcgaW5z
ZXJ0aW9ucygrKQotLS0KYmFzZS1jb21taXQ6IGFhMDNmNGEyYTM4NDYyZDFmNWVmZGYxYjQ3Zjdi
NjhiNzAzODg0NTkKY2hhbmdlLWlkOiAyMDI2MTExNy16eDI5dXNiLWMzYTkwYWI1OTM1NAoKQmVz
dCByZWdhcmRzLAotLSAgClN0ZWZhbiBEw7ZzaW5nZXIgPHN0ZWZhbmRvZXNpbmdlckBnbWFpbC5j
b20+CgoKLS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVh
ZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgt
cGh5Cg==
