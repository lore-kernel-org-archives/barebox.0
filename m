Delivery-date: Thu, 10 Dec 2026 18:12:46 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xbhhG-000ajl-1L
	for lore@lore.pengutronix.de;
	Thu, 10 Dec 2026 18:12:46 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id CB2A3202AE4
	for <lore@pengutronix.de>; Thu, 10 Dec 2026 18:12:41 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=P1OM8fIA;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=XoG54g00;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796922762;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=T7bolcBBE9oIbYmNmZb6VGIA69hFS2XIfuD7hvhO2sQ=;
	b=L8U0MNGh5Nc7QlsDP3L4QOAznKffAQ+w7gO+kjykz65RbCe6sDPHLH/eLHAnD19xRHyy8x
	vnvhyDMk/ZkwzLYtj6bn2BbWGessy8vjUFZXQhZVc5XXVO2HOrdxy+cJGzivMUtpGeY3ec
	kQB+xldoBFl79EPVxa9BGgpOg7l5F5Yidp8LH/RFxRbrjLeQEoQIVUA3uI4ae0qbATl8+H
	5lPG+jvbhUYLMQkq/a9FPL/w8K1TDu/2KHo3u6n+bXI4o2s5Y02mlLlvMpZidcquuEeaSV
	FRsAkSkEqjl1+u3B6rEPdDpQweWfxkMYlCUZN8+eBcxWIuFHnXR2/lx0tTjUgQ==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=P1OM8fIA;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=XoG54g00;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org"
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796922762; a=rsa-sha256;
	cv=none;
	b=T9f7TcRH5khVjVzW9YdmdIgzahGELIfcCyrYnGC/gwiNQjXV0NzyGMdq6PnkF+xW/9q+Ef
	kIQasy5Tnot9zUz9yS7JyrEZMhZRLli344EDpJQC86bgsallA8Y5e/3iGouwwu7aEmM3YI
	K5cpmDStRtgxQhU7TFKRTpBYAX78ALEkB1CrBeEHvQdxEMLDG8ZI5nWIs7b+6V1+DTxXQW
	woj2KdTHstZQv9DDPzRMqw+30yVb27dLz+ckNUsXC2vaihPr8ZfRYgVfHUwYEKHzO5sfdE
	FOEUy5FTLo3i1MaKqyOd2dNxtvrPQwlisFamEVChiHubKJxitpmyOOHo+/j5gw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=T7bolcBBE9oIbYmNmZb6VGIA69hFS2XIfuD7hvhO2sQ=; b=P1OM8fIA0hTTV9
	2AX5jWZ01vWRmQpzU5Nd57yXexk14W/kmcmlrcwCpdYQvCyTrEoyBvwNBHrTQdhrBKPhyAOvF2dwn
	UiIXrLI9Fi0gJc1oHJVPmLDgiE5MwXgJO7+yd0Omzm1m9E5Qiq/OaknnPdcKc7/bPcPefENpz3L6H
	gex+6DPUCJeuj7HhyYJ58TzZxphVDzF2XymrXUQlpNt7RRsOm5mh+rV+/6wKGUDVYntx8ApEgDzD3
	h33zxLqL9HP7yxePyg+wjR3D5/vZjkcQ29FqxKy1h1tE3iSrd+fluZC6QE1HnWDpoRaQ1tnVHGShy
	rX6G+DlE6vga3bf0n9Jw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhgp-0000000G694-1NzU;
	Thu, 10 Dec 2026 17:12:19 +0000
Received: from mail-lj1-x229.google.com ([2a00:1450:4864:20::229])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhgm-0000000G631-1O1k
	for barebox@lists.infradead.org;
	Thu, 10 Dec 2026 17:12:17 +0000
Received: by mail-lj1-x229.google.com with SMTP id 38308e7fff4ca-3afdc36f3abso459891fa.0
        for <barebox@lists.infradead.org>; Thu, 10 Dec 2026 09:12:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796922734; x=1797527534; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T7bolcBBE9oIbYmNmZb6VGIA69hFS2XIfuD7hvhO2sQ=;
        b=XoG54g00zrG+zSR6XhXQTDBrEj5C95gubg6P9MnclWAc0gXJXCtcCDHXa7jeRuduvQ
         RDGHtuLcmzOARFRH8LaUqCz47tEiMU1H8faU4iNWtn7TfrtwzEiQqWbfkAOsua+A9oJP
         k6PKXAtX/ygS9MbjM56/9aEB9fUlGuYtIxGZIdnI7q7UvPCpYQNS3zVNoOrd4mb+7wf1
         sxs8+Xjht8P5ErgDDj2YjSDUylNSWm7xHgWcYutDrC+zfh67OjiaIhBI8M+03Qu+fuqK
         mkukj83u7dmywxmHnNprFtviOysoVs7AOTbcJWbOxdvCXL3WtCSYhE/eyrpRGE+WlqqZ
         TfJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922734; x=1797527534;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T7bolcBBE9oIbYmNmZb6VGIA69hFS2XIfuD7hvhO2sQ=;
        b=r2mK5FXpobVtEcqa459Co7b4nfbTrFD4ZKV7bAIgk0ale7vKD/ZJJJLu8nTYh2MFe2
         5v+rZkbq9aGkTky/+sfKEwLf97fRpl/kpsEdiX61eukxwVX/fHM8Wgebbnxo/BKqT+7a
         kQjEXD9nSzpul7P6+bBUZEtxV1s8225n8/iwt4TQtcHFSWbOprzRh5NGsdDuoeHUBDap
         p8oqTnpXlaBY2Fh67rtG2QCJID6YUnvbpQLKZgh+9Ven3U1XszUcRH/QMllLGy6WVKsY
         fQS3nY1d+7YL52mFy9XkQ/4BuaAbjC6TguhtHj5xO7qej/kcXjdlF3iLZvTe8tvo6cUj
         EiIQ==
X-Gm-Message-State: AB4q+uF31CjTNxl16SYRU++CUOW/huYoadie4FgFoAzkBhki7okaO71V
	UPGMtlRN0q7cjTKjsat6Vp+hjsfrGEhiq0jKOkcwXLgQN8j94dzDD+t6wR/svrXz
X-Gm-Gg: AZFdTZeY/E5bpc63+y9ECzqTSwHCpKb7nNSzKSQpbMyJd4frS2j8VWRMvK3TVLxy9vM
	sAq/h3ICehq3ecggk/nNMTjaKzJlC32t4szMUYlDxcVmC7iSkJrmtLPygQe6coaK2ndoiWmfe4I
	QpEFOTgPJOmVWQONkQ/PtAFBkc8pYVPn+Hx7/FoL8C2uGXoEK1xRvcXoyMtJjKBnExY5gnQlZtZ
	GA7S/uofzPOhNkRCb1u2nvpdjC/AEEvZtIkQe4e6n/K/qS9taXaTs7MzVAfvWOvXU+8djMloP2O
	amqgzikenxXK9u+OQtdzXABiG5Z+hhBfLw8DnCECOluIPzjZnPjXLrC0L6hZFGeXjijMdv++pip
	z6Ve+y/al64uRREuvQjimVDhrVQoIk6GUtDIpVE5U1hwMfU/EfZ30WfeTAf187XbGliDQkEdO3t
	jPvx2qsn6dWEN+Q6jhL97o1GS2nRX4mi3xfvtJqkJtgpoKCL8iDVM8In2a59cJwjvvh5+8foTee
	pDn2ufVwZ4ldc1C70VRN+snliF/cJXokaTa6WIlT1Wmbkpo0q5zrooBKpbnl6zTlJciqk8tCFNw
	Q3Mf+3vVdNt6pjTyRN1OfO78GnyhuRDd+McgPjE1GuLg6FQZ6HPiy9Y=
X-Received: by 2002:a05:651c:a335:b0:3ae:7d51:5e5a with SMTP id 38308e7fff4ca-3b044a68a4fmr16415001fa.26.1796922733956;
        Thu, 10 Dec 2026 09:12:13 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b2931dcd84sm234571fa.35.2026.12.10.09.12.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:12:13 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 08/10] ARM: clep7212: drop the board specific timeout and debug bootarg
Date: Thu, 10 Dec 2026 20:11:55 +0300
Message-ID: <20261210171157.1073216-9-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210171157.1073216-1-eagle.alexander923@gmail.com>
References: <20261210171157.1073216-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_091216_404753_D7F3ED41 
X-CRM114-Status: GOOD (  12.05  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The default environment of the CLEP7212 lowers the autoboot
    timeout to two seconds and always appends earlyprintk to the kernel command
    line. Neither is board specific. The autoboot timeout is a matter of taste,
    and the generic default environment already sets one. earlyprintk is a debugging
    aid that should not be forced on every boot: for [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:229 listed in]
                             [list.dnswl.org]
 -0.0 DMARC_PASS             DMARC pass policy
X-BeenThere: barebox@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <barebox.lists.infradead.org>
List-Unsubscribe: <http://lists.infradead.org/mailman/options/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=unsubscribe>
List-Archive: <http://lists.infradead.org/pipermail/barebox/>
List-Post: <mailto:barebox@lists.infradead.org>
List-Help: <mailto:barebox-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=subscribe>
Sender: "barebox" <barebox-bounces@lists.infradead.org>
X-Rspamd-Queue-Id: CB2A3202AE4
X-Rspamd-Server: mx1
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	R_SPF_ALLOW(-0.20)[+mx:c];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MAILLIST(-0.20)[mailman];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	RCVD_COUNT_THREE(0.00)[4];
	RCPT_COUNT_TWO(0.00)[2];
	ARC_NA(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	TO_DN_SOME(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	MIME_TRACE(0.00)[0:+];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	FREEMAIL_FROM(0.00)[gmail.com];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	MID_RHS_MATCH_FROM(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	FORGED_SENDER_MAILLIST(0.00)[];
	RECEIVED_SPAMHAUS_PBL(0.00)[95.161.223.236:received];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	TAGGED_RCPT(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::229:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Stat-Signature: ghrafdkh5o6r17hy8s5zag8xnrbiapk1

The default environment of the CLEP7212 lowers the autoboot timeout to
two seconds and always appends earlyprintk to the kernel command line.

Neither is board specific. The autoboot timeout is a matter of taste, and
the generic default environment already sets one. earlyprintk is a
debugging aid that should not be forced on every boot: for a board whose
console configuration is already fully described by the device tree the
kernel reaches its console on its own.

Leave both to the user, who can still set global.autoboot_timeout and
global.linux.bootargs.debug in the environment.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/arm/boards/clep7212/defaultenv-clep7212/nv/autoboot_timeout | 1 -
 .../boards/clep7212/defaultenv-clep7212/nv/linux.bootargs.debug  | 1 -
 2 files changed, 2 deletions(-)
 delete mode 100644 arch/arm/boards/clep7212/defaultenv-clep7212/nv/autoboot_timeout
 delete mode 100644 arch/arm/boards/clep7212/defaultenv-clep7212/nv/linux.bootargs.debug

diff --git a/arch/arm/boards/clep7212/defaultenv-clep7212/nv/autoboot_timeout b/arch/arm/boards/clep7212/defaultenv-clep7212/nv/autoboot_timeout
deleted file mode 100644
index 0cfbf08886..0000000000
--- a/arch/arm/boards/clep7212/defaultenv-clep7212/nv/autoboot_timeout
+++ /dev/null
@@ -1 +0,0 @@
-2
diff --git a/arch/arm/boards/clep7212/defaultenv-clep7212/nv/linux.bootargs.debug b/arch/arm/boards/clep7212/defaultenv-clep7212/nv/linux.bootargs.debug
deleted file mode 100644
index 7106a19f79..0000000000
--- a/arch/arm/boards/clep7212/defaultenv-clep7212/nv/linux.bootargs.debug
+++ /dev/null
@@ -1 +0,0 @@
-earlyprintk
-- 
2.56.1



