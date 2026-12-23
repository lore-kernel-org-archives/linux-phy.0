Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4030606A31A
	for <linux-phy@archiver.kernel.org>; Wed, 23 Dec 2026 14:26:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HApi75Ii;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hh4fEHE2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3hH93E5N0IMAgHXThJkbRGSoacMQxIWty9gcAreEf3U=; b=HApi75Iij0qE/zUYysKxF2bYV+
	cZXPL3RPX+cjVL3BkTkbUFRx7fp7MB3WxgNwsjkhVpMBfjjrejcqTaI2Kq+31K0W1A0gqnthFc5L/
	QCPRMwsw4luVOin4fIYCv3cZ1Whkh67ghSWEFzymrhVzrauXeAih7yN+PIos7c0DQcYbEQdWHqqbB
	eJ0BI+ZC6uGimhrJNwlr6POnhF+D+FoI15aId5TGlwUHDhqz5Gon2bX3x76pNjgGhbzyiCOCH58WJ
	JwO9BGrxqJfbYkuzhVv22yZGtkKsGRwv2o1Y+/9yDysu4FxV09xn+MdFSzyEeQACpRmUUWT7paTTT
	WVq3b8Fg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgNI0-0000000DdHA-1wNN;
	Wed, 23 Dec 2026 14:26:00 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgNHk-0000000DdFq-40i3;
	Wed, 23 Dec 2026 14:25:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 58CE740828;
	Wed, 23 Dec 2026 14:25:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 976EC1F000D9;
	Wed, 23 Dec 2026 14:25:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798035944;
	bh=4bG7Sx+f5phOlbT4NyuJCM18xu1QKooicEDsodL8hro=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Hh4fEHE2TZwDguswF+yRP/7/yJP8+MfXvUvIdZALYepPt32caQn02jvMut15UQ/qD
	 jcXzzFWVYaUE+yGbGY377dK+6yO4wwerN0g+m65lIPIox5adQNOe5DANZIs8OXkXay
	 aVnBc8xF9SQKOvlPwFbEfusvBUvW3Bzp/daqQBNbu3RTwRIzsJlXvRKbBinIcOXrBr
	 P5V8b48IrklBvV2fH7GSQSn7ns5U+FxlIzR9IJYZ/bSanmhnfnhiBwiXh0qEp+9c6j
	 HpRy5itJwl6gXvJxQ13T5OIqotFM8e88eXEsC4VhPxwtZw7NphwyF78hGPo1+fnNAl
	 uEKWiiAkqgs4Q==
Date: Wed, 23 Dec 2026 19:55:34 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Joey Lu <a0987203069@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Arnd Bergmann <arnd@arndb.de>, Catalin Marinas <catalin.marinas@arm.com>, 
	Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
	Hui-Ping Chen <hpchen0nvt@gmail.com>, Joey Lu <yclu4@nuvoton.com>, linux-phy@lists.infradead.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v10 4/4] phy: nuvoton: phy-ma35d1-usb2: extend to
 dual-port with OTG support
Message-ID: <ayvZ13ZoRXRjclVd@debian>
References: <20261202014001.424366-1-a0987203069@gmail.com>
 <20261202014001.424366-5-a0987203069@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261202014001.424366-5-a0987203069@gmail.com>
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
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCBEZWMgMDIsIDIwMjYgYXQgMDk6NDA6MDFBTSArMDgwMCwgSm9leSBMdSB3cm90ZToK
PiBQSFkwIGFuZCBQSFkxIHVzZSB0aGUgc2FtZSBwb3dlci1vbi9yZXNldCBzZXF1ZW5jZSBpbiBV
U0JQTUlTQ1IsIHdpdGgKPiBQSFkxIGNvbnRyb2wgYml0cyBzaGlmdGVkIDE2IHBvc2l0aW9ucyBy
ZWxhdGl2ZSB0byBQSFkwLiAgQSBzZXBhcmF0ZQo+IGRyaXZlciBmb3IgUEhZMSB3b3VsZCBkdXBs
aWNhdGUgdGhpcyBsb2dpYywgc28gdGhlIGV4aXN0aW5nIGRyaXZlciBpcwo+IGV4dGVuZGVkIHRv
IG1hbmFnZSBib3RoIHBvcnRzLgo+IAo+IFRoZSBvcmlnaW5hbCBkcml2ZXIgcG9sbGVkIG9ubHkg
REVWQ0tTVEIgYWZ0ZXIgcmVsZWFzaW5nIFBIWTAgZnJvbQo+IHJlc2V0LiAgV2hlbiBVU0IwIG9w
ZXJhdGVzIGluIGhvc3QgbW9kZSAoVVNCIElEIHBpbiBmbG9hdGluZyBvciB0aWVkCj4gaGlnaCkg
b25seSBIU1RDS1NUQiBhbmQgQ0sxMk1TVEIgYXNzZXJ0OyBERVZDS1NUQiBuZXZlciBzZXRzLiAg
UG9sbGluZwo+IGV4Y2x1c2l2ZWx5IGZvciBERVZDS1NUQiBpbiBob3N0IG1vZGUgY2F1c2VzIGEg
MSBtcyB0aW1lb3V0IG9uIGV2ZXJ5Cj4gcGh5X2luaXQoKSBjYWxsIGZyb20gdGhlIEVIQ0kgZHJp
dmVyLiAgVGhlIGluaXQgY2FsbGJhY2sgaXMgY2hhbmdlZCB0bwo+IGFjY2VwdCBlaXRoZXIgaG9z
dC1tb2RlIG9yIGRldmljZS1tb2RlIGNsb2NrIHN0YWJpbGl0eSwgd2hpY2hldmVyCj4gYXNzZXJ0
cyBmaXJzdC4KPiAKPiBUaGUgaW5pdCBjYWxsYmFjayBoYW5kbGVzIFBIWSByZXNldCBhbmQgY2xv
Y2stc3RhYmxlIHBvbGxpbmcuICBUaGUKPiBwb3dlcl9vbiBhbmQgcG93ZXJfb2ZmIGNhbGxiYWNr
cyBvbmx5IGdhdGUgdGhlIEhVU0JIMF9HQVRFIGNsb2NrIHNoYXJlZAo+IGJ5IGJvdGggcG9ydHMs
IHNvIGl0IHN0YXlzIG9mZiB3aGVuIG5laXRoZXIgcG9ydCBpcyBpbiB1c2UuICBJZiBhIFBIWQo+
IGFscmVhZHkgaW4gb3BlcmF0aW9uIG1vZGUgZG9lcyBub3QgcmVwb3J0IHN0YWJsZSBjbG9ja3Ms
IGl0IGlzIHJlc2V0Cj4gYmVmb3JlIGZhaWxpbmcuCj4gCj4gQSByZWFkLW9ubHkgVVNCIHJvbGUg
c3dpdGNoIGlzIHJlZ2lzdGVyZWQgZm9yIFBIWTAgdG8gZXhwb3NlIHRoZSBVU0IwCj4gcm9sZSB0
byB1c2Vyc3BhY2UgdmlhIHRoZSBzdGFuZGFyZCByb2xlLXN3aXRjaCBzeXNmcyBpbnRlcmZhY2Uu
ICBUaGUKPiAuc2V0IGNhbGxiYWNrIHJldHVybnMgLUVPUE5PVFNVUFAgYmVjYXVzZSB0aGUgaGFy
ZHdhcmUgbXV4IGlzIGZ1bGx5Cj4gYXV0b21hdGljIHdpdGggbm8gc29mdHdhcmUgb3ZlcnJpZGUg
cGF0aC4gIFdoZW4gQ09ORklHX1VTQl9ST0xFX1NXSVRDSAo+IGlzIG5vdCBlbmFibGVkLCB0aGUg
cmVnaXN0cmF0aW9uIHJldHVybnMgLUVOT0RFViBhbmQgdGhlIGRyaXZlciBza2lwcwo+IHRoZSBy
b2xlIHN3aXRjaCBncmFjZWZ1bGx5IHdpdGhvdXQgZmFpbGluZyBwcm9iZS4KPiAKPiBUd28gbmV3
IG9wdGlvbmFsIGRldmljZS10cmVlIHByb3BlcnRpZXMgYXJlIGltcGxlbWVudGVkOgo+ICAgLSBu
dXZvdG9uLHJjYWxjb2RlOiB3cml0ZXMgcGVyLXBvcnQgNC1iaXQgcmVzaXN0b3IgY2FsaWJyYXRp
b24gdHJpbQo+ICAgICBjb2RlcyB0byB0aGUgUkNBTENPREUgZmllbGQgaW4gVVNCUE1JU0NSLgo+
ICAgLSBudXZvdG9uLG9jLWFjdGl2ZS1oaWdoOiBzZXRzIHRoZSBVSE9WUkNVUkggYml0IGluIE1J
U0NGQ1IwIHRvIHRyZWF0Cj4gICAgIHRoZSBvdmVyLWN1cnJlbnQgZGV0ZWN0IGlucHV0IGFzIGFj
dGl2ZS1oaWdoLiAgV2hlbiBhYnNlbnQsIHRoZSBiaXQKPiAgICAgaXMgY2xlYXJlZCAoYWN0aXZl
LWxvdykgcmVnYXJkbGVzcyBvZiB0aGUgYm9vdGxvYWRlciBzZXR0aW5nLgo+IAo+IFNpZ25lZC1v
ZmYtYnk6IEpvZXkgTHUgPGEwOTg3MjAzMDY5QGdtYWlsLmNvbT4KClJldmlld2VkLWJ5OiBNYW5p
dmFubmFuIFNhZGhhc2l2YW0gPG1hbml2YW5uYW4uc2FkaGFzaXZhbUBvc3MucXVhbGNvbW0uY29t
PgoKLSBNYW5pCgotLSAK4K6u4K6j4K6/4K614K6j4K+N4K6j4K6p4K+NIOCumuCupOCuvuCumuCu
v+CuteCuruCvjQoKLS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmlu
ZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8v
bGludXgtcGh5Cg==
