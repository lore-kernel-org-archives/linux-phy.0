Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D146606A682
	for <linux-phy@archiver.kernel.org>; Mon, 14 Dec 2026 11:19:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ghcSd9xI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XBSAbA5B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=E0UHvT7oEn/dkpgwOHZ7Bru6WxZ+9tVvw9qDdJTcs9c=; b=ghcSd9xI51ieLbc8/BifMkNgU9
	d7QoRclCJC+HixA6+J7csytUzJhTakd3NWA+LRz7fFKrWCMl6qRrT/BP5f3NBlkMkGoNOLPExKfk8
	QtnwbnM3MD6QEkUp606U1aXt5oke9FljREox5kV+FKEjMVpD6TJwWshnJ+2Y1EPbHfAfBZ5GJfi1O
	gz1tJ99XcitGFV+Qltca6yySeSSzANVfaUersxZnQI9x/wIkq9Ch5rIRqqHM1hDxB5cK1cAHP/TZ6
	wezwUxjYGD0uXwmK0LlrYaiHij4qCSyDzKD0f8pV/IgGpscYbhQb2Zd3HSXdep6TTQ0S4av3BZow2
	FuQ1PG0Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd45u-00000007KJL-0uEk;
	Mon, 14 Dec 2026 11:19:50 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd45s-00000007KHz-3bet
	for linux-phy@lists.infradead.org;
	Mon, 14 Dec 2026 11:19:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 421A0620F3;
	Mon, 14 Dec 2026 11:19:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47DEC1F01564;
	Mon, 14 Dec 2026 11:19:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797247188;
	bh=sriuNvNA92wF7JnRaOs1J/PgMRMilIdXnLvJ7Bi/2F0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XBSAbA5BZBnXgc/vR7sul2/dlg807YgVkUfqPILlu9VAv9sQX67YABYOwCyRfV8Fj
	 ffTqIkm+XLrtuCZCNZIgGLne0jKUws+UTVisAliQVr4HWevqKCtFYi9v5SPcUbqwkk
	 LgirPJHnoNiN3p6LLo9ydTS4uT6mqCsNKOBjJKYlKqlD3qs+8Ji6qdEDqJN/JJt6GY
	 K2VHpm7WyS/n0cthIXAhfKTaclKqXTmHTjVxYdE05F7oSXZvHsXRkkfkjQYeUxQH9O
	 lfTGYhG1ZVtXWgRtcG1ZqHSsgIm8GkLmcQxnmqeS3Rn6eN/ptow9y31nHDZ5RspqtU
	 31Fing34ZcRHg==
Message-ID: <sashiko-outbox-268424@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 10/22] dt-bindings: firmware: qcom,scm: document
 Camano SCM Firmware Interface
To: "Aditya Choudhury" <mail@inferno0230.in>, "Bjorn Andersson" <andersson@kernel.org>, "Konrad
 Dybcio" <konradybcio@kernel.org>, "Abel Vesa" <abelvesa@kernel.org>, "Vinod
 Koul" <vkoul@kernel.org>, "Neil Armstrong" <neil.armstrong@linaro.org>, "Manivannan
 Sadhasivam" <mani@kernel.org>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>, "Thomas
 Gleixner" <tglx@kernel.org>, "Radu Rendec" <radu@rendec.net>, "Will Deacon" <will@kernel.org>, "Robin
 Murphy" <robin.murphy@arm.com>, =?utf-8?b?Sm9lcmcgUm9lZGVsIChBTUQp?= <joro@8bytes.org>, "Jassi
 Brar" <jassisinghbrar@gmail.com>, "Srinivas Kandagatla" <srini@kernel.org>, "Amit
 Kucheria" <amitk@kernel.org>, "Thara Gopinath" <thara.gopinath@gmail.com>, "Rafael
 J. Wysocki" <rafael@kernel.org>, "Daniel Lezcano" <daniel.lezcano@kernel.org>, "Zhang
 Rui" <rui.zhang@intel.com>, "Lukasz Luba" <lukasz.luba@arm.com>, "Herbert
 Xu" <herbert@gondor.apana.org.au>, "David S. Miller" <davem@davemloft.net>, "Robert
 Marko" <robimarko@gmail.com>, "Guru Das Srinagesh" <linux@gurudas.dev>, "Viresh
 Kumar" <viresh.kumar@linaro.org>, "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Wesley
 Cheng" <quic_wcheng@quicinc.com>, "Frank Li" <Frank.Li@kernel.org>, "Bartosz
 Golaszewski" <brgl@kernel.org>, "Krzysztof Kozlowski" <krzk@kernel.org>, "Georgi
 Djakov" <djakov@kernel.org>, "Ulf Hansson" <ulfh@kernel.org>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-crypto@vger.kernel.org, linux-usb@vger.kernel.org, dmaengine@vger.kernel.org, olteanv@gmail.com
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-10-05cf157bf454@inferno0230.in>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-10-05cf157bf454@inferno0230.in>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 11:19:45 +0000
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gZHQtYmluZGluZ3M6IHFjb20s
c2NtOiBxY29tLHNjbS1jYW1hbm8gb21pdHRlZCBmcm9tIGludGVycnVwdHMKICBhbGxvd2xpc3QK
LS0KCmNvbW1pdCAxNmIxNDE3MGRlNmUxNGZiOWNmODEyYWE3OTA5NDIxYjNmZjEzNjc5CkF1dGhv
cjogQWRpdHlhIENob3VkaHVyeSA8bWFpbEBpbmZlcm5vMDIzMC5pbj4KCmR0LWJpbmRpbmdzOiBm
aXJtd2FyZTogcWNvbSxzY206IGRvY3VtZW50IENhbWFubyBTQ00gRmlybXdhcmUgSW50ZXJmYWNl
CgpUaGlzIGNvbW1pdCBhZGRzIHRoZSBxY29tLHNjbS1jYW1hbm8gY29tcGF0aWJsZSBzdHJpbmcg
dG8gdGhlIFF1YWxjb21tIFNDTQpmaXJtd2FyZSBiaW5kaW5nIHNjaGVtYS4KCj4gZGlmZiAtLWdp
dCBhL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9maXJtd2FyZS9xY29tLHNjbS55
YW1sIGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL2Zpcm13YXJlL3Fjb20sc2Nt
LnlhbWwKPiBpbmRleCBmYjNkYTY2NDQzZWQ3Li43YmQxZGMxYjExYTFmIDEwMDY0NAo+IC0tLSBh
L0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9maXJtd2FyZS9xY29tLHNjbS55YW1s
Cj4gKysrIGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL2Zpcm13YXJlL3Fjb20s
c2NtLnlhbWwKPiBAQCAtMjMsNiArMjMsNyBAQCBwcm9wZXJ0aWVzOgo+ICAgICAgICAtIGVudW06
Cj4gICAgICAgICAgICAtIHFjb20sc2NtLWFwcTgwNjQKPiAgICAgICAgICAgIC0gcWNvbSxzY20t
YXBxODA4NAo+ICsgICAgICAgICAgLSBxY29tLHNjbS1jYW1hbm8KPiAgICAgICAgICAgIC0gcWNv
bSxzY20tZWxpemEKPiAgICAgICAgICAgIC0gcWNvbSxzY20tZ2x5bXVyCj4gICAgICAgICAgICAt
IHFjb20sc2NtLWhhbGxpZGF5CgpbU2V2ZXJpdHk6IExvd10KU2hvdWxkIHFjb20sc2NtLWNhbWFu
byBhbHNvIGJlIGFkZGVkIHRvIHRoZSBpbnRlcnJ1cHRzIGFsbG93bGlzdCBpbiBhbGxPZj8KClRo
ZSBpbnZlcnRlZCBhbGxPZiBydWxlIHNldHMgaW50ZXJydXB0czogZmFsc2UgZm9yIGV2ZXJ5IGNv
bXBhdGlibGUgb21pdHRlZApmcm9tIHRoYXQgZW51bSwgc28gZHRic19jaGVjayB3aWxsIHJlamVj
dCBhIENhbWFubyBTQ00gbm9kZSB0aGF0IHNwZWNpZmllcwp0aGUgb3B0aW9uYWwgd2FpdC1xdWV1
ZSBpbnRlcnJ1cHQuCgpFdmVyeSBvdGhlciBTTTg0NTArIG1vYmlsZSBTb0MgaW4gdGhpcyBzY2hl
bWEgKHN1Y2ggYXMgcWNvbSxzY20tc204NTUwIGFuZApxY29tLHNjbS1taWxvcykgaXMgaW4gdGhl
IGFsbG93bGlzdCwgYW5kIHFjb21fc2NtX3Byb2JlKCkgZmFsbHMgYmFjayB0bwpwbGF0Zm9ybV9n
ZXRfaXJxX29wdGlvbmFsKCkgd2hlbiB3YWl0LXF1ZXVlIElSUSBkaXNjb3ZlcnkgZmFpbHMuICBC
ZWNhdXNlCkNhbWFubyBpcyBTTTc1NTAsIG9taXR0aW5nIGl0IGxlYXZlcyB0aGUgc2NoZW1hIGlu
Y29uc2lzdGVudCB3aXRoIHNpYmxpbmdzLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBz
Oi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIxNC1zbTc1NTAtc29jLWlkLXYxLXYyLTAt
MDVjZjE1N2JmNDU0QGluZmVybm8wMjMwLmluP3BhcnQ9MTAKCi0tIApsaW51eC1waHkgbWFpbGlu
ZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFk
ZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
