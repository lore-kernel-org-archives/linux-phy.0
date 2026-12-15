Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D36B7606A31D
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 19:06:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4asrGfu0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iOVeod6C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Cwig2BxMn1BsMEl+qV8c/rMzNX8O9LhYEn78tHYg2To=; b=4asrGfu0Jn7WbyZlciC4ZPz88C
	NYpBpGgUtARQUdgYUO48KnDCjF7Vf7Z2gdZMDjVGp8wqUXJpAQx1h834U7IPkDeb1N/o/+aWcGl2C
	K6oHReROxoyzKbUXLUUG2SGz0VDhy6Rxss23mgU07tsmEbYe5I5TgBbbAwWA0KC+mBqrNigbYPrjh
	l7Mn8iG9x3ecg4ctfIIfCY5OWSW/cQDL8VGEFHQOB8grJjITFFVl9hrin8q1ozVRX0RsWB6rSKTUT
	F/IvwPYjRG8k6dOoOuZns9Lz4H6T29/zVQQ2UfJ31VA6g/LAnPV0tsytS+JALiOUe6LDHaBc3REu+
	OaymKR1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXrI-0000000BQVR-24Gy;
	Tue, 15 Dec 2026 19:06:44 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXrG-0000000BQV9-3uSY
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 19:06:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 329D560A8D;
	Tue, 15 Dec 2026 19:06:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 696BA1F00936;
	Tue, 15 Dec 2026 19:06:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797361601;
	bh=QpAOKSbBdeES+Vn0Td2WK1sYnS8sGnQy1EKEihxxvhk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iOVeod6CkKD/nS09iu0cBRIaztvGILMKuWWaYhxcbY9lDBeIguoLJUjAZfu2OAqK8
	 ZZRyHRLu7jbAEmz+EApVTshqhEVFZJ1LyW+PUFvSe324Rrh635x0xM7qzuiA2UE2ZT
	 VmdVrm8nj9lt6p5xihaNTGJ/EveFqzE+dUYWeLY5YLhxlZNDdQY82zATb0mPMf19qA
	 USSBO/ofTdUT8eAb0I2Xe9Lf0ZQnXiRmDkVwpnq8wXk8znjCfXFKxeOcR6wqE6E17d
	 DQh7unOtcj3WbC0QDpj0JqZkRpHhRgBQPwLSql5x51QE1CkpucpYqBa2NofVxrI9Dv
	 OBHMCxpfQgtuQ==
Message-ID: <sashiko-outbox-271310@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 8/8] ARM: dts: qcom: apq8074-dragonboard: enable the
 HSIC host
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-phy@lists.infradead.org, linux-usb@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261215-msm8974-usb-hsic-v2-8-f0ecf46d43bb@oss.qualcomm.com>
References: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
 <20261215-msm8974-usb-hsic-v2-8-f0ecf46d43bb@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 19:06:40 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gQVJNOiBkdHM6IHFjb206
IFVTQjQ2MDQgaHViIHZkZC1zdXBwbHkgdXNlcyAxLjhWIHBtODk0MV9zMwogIGluc3RlYWQgb2Yg
My4zVgotLQoKY29tbWl0IGYyODFmZDYzNGFmNDJiNzYyYmE0NmJhYWNjZjVkNzRiZjBiYjI2ZDYK
QXV0aG9yOiBEbWl0cnkgQmFyeXNoa292IDxkbWl0cnkuYmFyeXNoa292QG9zcy5xdWFsY29tbS5j
b20+CgpBUk06IGR0czogcWNvbTogYXBxODA3NC1kcmFnb25ib2FyZDogZW5hYmxlIHRoZSBIU0lD
IGhvc3QKClRoaXMgY29tbWl0IGVuYWJsZXMgdGhlIEhTSUMgaG9zdCBjb250cm9sbGVyIG9uIHRo
ZSBBUFE4MDc0IERyYWdvbmJvYXJkCmFuZCBkZXNjcmliZXMgdGhlIG9uYm9hcmQgU01TQyBVU0I0
NjA0IGh1YiBhbG9uZyB3aXRoIGl0cyByZXNldCBHUElPCnBpbmN0cmwgc3RhdGUuCgo+IGRpZmYg
LS1naXQgYS9hcmNoL2FybS9ib290L2R0cy9xY29tL3Fjb20tYXBxODA3NC1kcmFnb25ib2FyZC5k
dHMgYi9hcmNoL2FybS9ib290L2R0cy9xY29tL3Fjb20tYXBxODA3NC1kcmFnb25ib2FyZC5kdHMK
PiBpbmRleCAwODNmZDhmYTBhZWEyLi4wMjE4M2IzN2RkYmU1IDEwMDY0NAo+IC0tLSBhL2FyY2gv
YXJtL2Jvb3QvZHRzL3Fjb20vcWNvbS1hcHE4MDc0LWRyYWdvbmJvYXJkLmR0cwo+ICsrKyBiL2Fy
Y2gvYXJtL2Jvb3QvZHRzL3Fjb20vcWNvbS1hcHE4MDc0LWRyYWdvbmJvYXJkLmR0cwoKWyAuLi4g
XQoKPiBAQCAtNDg3LDYgKzQ5NSwyNSBAQCAmdXNiX2hzMl9waHkgewo+ICAJcWNvbSxpbml0LXNl
cSA9IC9iaXRzLyA4IDwweDEgMHg2Mz47Cj4gIH07Cj4gIAo+ICsmdXNiX2hzaWMgewo+ICsJcGlu
Y3RybC0wID0gPCZoc2ljX2h1Yl9yc3RfZGVmYXVsdD47Cj4gKwlwaW5jdHJsLW5hbWVzID0gImRl
ZmF1bHQiOwo+ICsKPiArCXN0YXR1cyA9ICJva2F5IjsKPiArCj4gKwkjYWRkcmVzcy1jZWxscyA9
IDwxPjsKPiArCSNzaXplLWNlbGxzID0gPDA+Owo+ICsKPiArCS8qIFNNU0MgVVNCNDYwNCBodWIs
IHN0YW5kYWxvbmUgbW9kZSAoU01CdXMgY29uZmlnIG5vdCB1c2FibGUpICovCj4gKwlodWJAMSB7
Cj4gKwkJY29tcGF0aWJsZSA9ICJ1c2I0MjQsNDYwNCI7Cj4gKwkJcmVnID0gPDE+Owo+ICsJCWNs
b2NrcyA9IDwmcnBtY2MgUlBNX1NNRF9DWE9fRDE+Owo+ICsJCXJlc2V0LWdwaW9zID0gPCZwbTg5
NDFfZ3Bpb3MgOCBHUElPX0FDVElWRV9MT1c+Owo+ICsJCXZkZC1zdXBwbHkgPSA8JnBtODk0MV9z
Mz47CgpbU2V2ZXJpdHk6IE1lZGl1bV0KU2hvdWxkIHZkZC1zdXBwbHkgcG9pbnQgdG8gdGhlIGh1
YidzIDMuM1Ygc3VwcGx5IGluc3RlYWQgb2YgcG04OTQxX3MzPwoKSW4gdGhpcyBEVFMsIHBtODk0
MV9zMyBpcyBhIGZpeGVkIDEuOFYgcmFpbCwgd2hlcmVhcwpEb2N1bWVudGF0aW9uL2RldmljZXRy
ZWUvYmluZGluZ3MvdXNiL21pY3JvY2hpcCx1c2IyNTE0LnlhbWwgZGVmaW5lcwp2ZGQtc3VwcGx5
IGZvciB1c2I0MjQsNDYwNCBhcyBhIDMuM1Ygc3VwcGx5IChjb25zaXN0ZW50IHdpdGgKaHNpY19o
dWJfcnN0X2RlZmF1bHQgdXNpbmcgUE04OTQxX0dQSU9fVlBIKS4KCkJlY2F1c2Ugb25ib2FyZF91
c2JfZGV2IGNvbnRyb2xzIGh1YiBwb3dlciB2aWEgdmRkLXN1cHBseSwgdGhpcyBiaW5kcyB0aGUK
d3JvbmcgMS44ViByYWlsIGFuZCBsZWF2ZXMgdGhlIGh1YidzIGFjdHVhbCAzLjNWIHJhaWwgdW5t
YW5hZ2VkIGlmCnJlZ3VsYXRvciBjb25zdHJhaW50cyBjaGFuZ2UuCgotLSAKU2FzaGlrbyBBSSBy
ZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjE1LW1zbTg5NzQt
dXNiLWhzaWMtdjItMC1mMGVjZjQ2ZDQzYmJAb3NzLnF1YWxjb21tLmNvbT9wYXJ0PTgKCi0tIAps
aW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBz
Oi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
