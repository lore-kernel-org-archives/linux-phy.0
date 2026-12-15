Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94AD4606A31D
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 19:04:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZQ7g5v32;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U9JWQhqJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8I4M5muvM1Q6ILGB2vK1zJvwzDrfiwYGTTsN6qN5Bow=; b=ZQ7g5v322YRTqSoefkBxo0YeZo
	SXKxIO4j7fuefks5OUS6R2MSm6BZblswdcPWkZbLg56HgQesT5d+pxW8sCAb6bZqF8RNMM3b9Aha/
	riuIalG7MUosyxk068FC8EU6wZOuy+bxKSZTknAxsvJzO+j6ppuYm8LERiYbYBcK+uutYoFe9KcNT
	RXvDKX6CsL0Zdxj6y2++gyQjdHeHFnbeFyiWKNSXXIbDVTbkeMkUPD92uuOPZtahVetWBAWErauqf
	1ZtrMqxYZn5U0DlVjKGO5rPCWD3qTQ+YJsKD3F6pHC8fEaFkkccrBfewltWPk4axqov7kMVom443P
	BjZnlT1Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXoi-0000000BPqv-3slF;
	Tue, 15 Dec 2026 19:04:05 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXoh-0000000BPqp-35I4
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 19:04:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7674843270;
	Tue, 15 Dec 2026 19:04:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D837D1F00936;
	Tue, 15 Dec 2026 19:04:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797361442;
	bh=inFBuGuAJ422uWvTFjCcaaZ3eJ6ILIbD9uI0Atj3e6o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U9JWQhqJMuSLmj5vJcXmsDn5NVGKimA3g1CEvLvQlb0ALIGlxNtNaCMXWIEyUxV7X
	 AHncip2W0WTR36XgRpYIy++GSoKhNT6CCCBSj1ZhaWhvDYLwBCgY5duNFIhkG9x7pU
	 kak2TfXyk4PUZU7pFDmVXOaqZTXlk0/ciW/M3jx5SRhVKorCqNDMrDsVuHwEDkLWiC
	 KWoXOazP/4wQ3eK1DFqA7HkDw01Z+rknLpx8zGkK9f+UbqcLz0vzVbnnpJ3ypXS0g0
	 Fc5/Za2eo/e+3BjbYyvXBetErmMJminrgkZTMSAajw+hsA1c5VJpsazhgGhYYYK6Mz
	 6aRH+itHikGKg==
Message-ID: <sashiko-outbox-271305@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/8] clk: qcom: gcc-msm8974: attach the CX power
 domain
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-phy@lists.infradead.org, linux-usb@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261215-msm8974-usb-hsic-v2-3-f0ecf46d43bb@oss.qualcomm.com>
References: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
 <20261215-msm8974-usb-hsic-v2-3-f0ecf46d43bb@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 19:04:01 +0000
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gY2xrOiBxY29tOiBnY2MtbXNt
ODk3NDogY29tbWl0IG1lc3NhZ2UgbWlzc3RhdGVzIGRlc2MtPnVzZV9ycG0KICBiZWhhdmlvcgot
LQoKY29tbWl0IDgyNjg4NmM1ZWVhN2I2ODZkZDJjMWNjNGY5OGFiNjNjNmRlNzc1ZTQKQXV0aG9y
OiBEbWl0cnkgQmFyeXNoa292IDxkbWl0cnkuYmFyeXNoa292QG9zcy5xdWFsY29tbS5jb20+Cgo+
IGNsazogcWNvbTogZ2NjLW1zbTg5NzQ6IGF0dGFjaCB0aGUgQ1ggcG93ZXIgZG9tYWluCj4KPiBU
aGUgVVNCIEhTIEhTSUMgR0RTQyBzaXRzIGluIHRoZSBWRERDWCBwb3dlciBkb21haW4gYW5kIGl0
cyBjb25zdW1lcgo+IHJlcXVpcmVzIHRoZSBDWCBjb3JuZXIgYXQgbm9taW5hbCBvciBhYm92ZSB3
aGlsZSBvcGVyYXRpbmcuIFNldAo+IHVzZV9ycG0gc28gdGhlIGNvbW1vbiBwcm9iZSBhdHRhY2hl
cyB0aGUgcG93ZXIgZG9tYWluIGRlc2NyaWJlZCBvbgo+IHRoZSBjbG9jayBjb250cm9sbGVyIG5v
ZGUgYW5kIHRoZSBHRFNDcyByZWdpc3RlciBhcyBpdHMgc3ViZG9tYWlucywKPiBsZXR0aW5nIHRo
ZSBnZW5wZCBjb3JlIHByb3BhZ2F0ZSBjb25zdW1lciBwZXJmb3JtYW5jZS1zdGF0ZSB2b3RlcyB1
cAo+IHRvIENYLgo+Cj4gU2lnbmVkLW9mZi1ieTogRG1pdHJ5IEJhcnlzaGtvdiA8ZG1pdHJ5LmJh
cnlzaGtvdkBvc3MucXVhbGNvbW0uY29tPgoKW1NldmVyaXR5OiBMb3ddCklzIHRoZSBjb21taXQg
bWVzc2FnZSBhY2N1cmF0ZSBhYm91dCB3aGF0IHNldHRpbmcgdXNlX3JwbSBkb2VzPwoKTmVpdGhl
ciBwb3dlci1kb21haW4gYXR0YWNobWVudCBub3IgR0RTQyBzdWJkb21haW4gcmVnaXN0cmF0aW9u
IGRlcGVuZHMgb24KZGVzYy0+dXNlX3JwbS4gIHBsYXRmb3JtX3Byb2JlKCkgYW5kIHFjb21fY2Nf
cmVhbGx5X3Byb2JlKCkgYXR0YWNoIHBvd2VyCmRvbWFpbnMgdW5jb25kaXRpb25hbGx5IGJlZm9y
ZSBjaGVja2luZyBkZXNjLT51c2VfcnBtLCBhbmQgZ2RzY19yZWdpc3RlcigpCmFkZHMgR0RTQyBz
dWJkb21haW5zIHJlZ2FyZGxlc3Mgb2YgaXQuCgpJbiBxY29tX2NjX3JlYWxseV9wcm9iZSgpLCBk
ZXNjLT51c2VfcnBtIGluc3RlYWQgZW5hYmxlcyBydW50aW1lIFBNIGJlZm9yZQpjbG9jayByZWdp
c3RyYXRpb24uICBUaGF0IGNhdXNlcyBjbGtfcG1fcnVudGltZV9pbml0KCkgdG8gbWFyayBldmVy
eSBHQ0MKY2xvY2sgYXMgcnVudGltZS1QTS1tYW5hZ2VkLCBsZXR0aW5nIHRoZSBjb250cm9sbGVy
IHJ1bnRpbWUtc3VzcGVuZCBhbmQKZHJvcCBpdHMgVkREQ1ggdm90ZSB3aGVuIGFsbCBjbG9ja3Mg
YW5kIEdEU0NzIGFyZSBpZGxlLgoKVXBkYXRpbmcgdGhlIHN1YmplY3QgYW5kIGNvbW1pdCBtZXNz
YWdlIHRvIGRlc2NyaWJlIGVuYWJsaW5nIHJ1bnRpbWUgUE0gZm9yCnRoZSBHQ0MgY29udHJvbGxl
ciBhbmQgaXRzIGNsb2NrcyB3b3VsZCBiZXR0ZXIgbWF0Y2ggdGhlIGNoYW5nZS4KCi0tIApTYXNo
aWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTUt
bXNtODk3NC11c2ItaHNpYy12Mi0wLWYwZWNmNDZkNDNiYkBvc3MucXVhbGNvbW0uY29tP3BhcnQ9
MwoKLS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5v
cmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5
Cg==
